import SceneKit
import UIKit

/// Soft HT SoftDRingSnaffleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDRingSnaffleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHXBlooms(on: root)
        addFHXStems(on: root)
        addFHXLeaves(on: root)
        addFHXBees(on: root)
        addFHXDew(on: root)
        addFHXGrass(on: root)
        addFHXButterfly(on: root)
        addFHXStone(on: root)
        addFHXSoil(on: root)
        addFHXCloth(on: root)
        addFHXBase(on: root)
        addFHXShadow(on: root)
        polishSoftDRingSnaffleMossCrestMaterials(on: root)
    }

    private static func addFHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDRingSnaffleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHXStems(on root: SCNNode) {
        if root.childNode(withName: "htFHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDRingSnaffleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDRingSnaffleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHXBees(on root: SCNNode) {
        if root.childNode(withName: "htFHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDRingSnaffleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHXDew(on root: SCNNode) {
        if root.childNode(withName: "htFHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDRingSnaffleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDRingSnaffleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDRingSnaffleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHXStone(on root: SCNNode) {
        if root.childNode(withName: "htFHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDRingSnaffleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDRingSnaffleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDRingSnaffleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHXBase(on root: SCNNode) {
        if root.childNode(withName: "htFHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDRingSnaffleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDRingSnaffleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDRingSnaffleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
