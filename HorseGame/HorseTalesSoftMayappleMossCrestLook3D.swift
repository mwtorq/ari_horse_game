import SceneKit
import UIKit

/// Soft HT SoftMayappleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMayappleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTakBlooms(on: root)
        addTakStems(on: root)
        addTakLeaves(on: root)
        addTakBees(on: root)
        addTakDew(on: root)
        addTakGrass(on: root)
        addTakButterfly(on: root)
        addTakStone(on: root)
        addTakSoil(on: root)
        addTakCloth(on: root)
        addTakBase(on: root)
        addTakShadow(on: root)
        polishSoftMayappleMossCrestMaterials(on: root)
    }

    private static func addTakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMayappleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTakStems(on root: SCNNode) {
        if root.childNode(withName: "htTakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMayappleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMayappleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTakBees(on root: SCNNode) {
        if root.childNode(withName: "htTakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMayappleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTakDew(on root: SCNNode) {
        if root.childNode(withName: "htTakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMayappleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTakGrass(on root: SCNNode) {
        if root.childNode(withName: "htTakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMayappleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMayappleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTakStone(on root: SCNNode) {
        if root.childNode(withName: "htTakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMayappleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTakSoil(on root: SCNNode) {
        if root.childNode(withName: "htTakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMayappleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTakCloth(on root: SCNNode) {
        if root.childNode(withName: "htTakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMayappleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTakBase(on root: SCNNode) {
        if root.childNode(withName: "htTakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMayappleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTakShadow(on root: SCNNode) {
        if root.childNode(withName: "htTakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTakShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMayappleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMayappleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
