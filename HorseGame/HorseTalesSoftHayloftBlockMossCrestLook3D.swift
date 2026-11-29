import SceneKit
import UIKit

/// Soft HT SoftHayloftBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTLBlooms(on: root)
        addGTLStems(on: root)
        addGTLLeaves(on: root)
        addGTLBees(on: root)
        addGTLDew(on: root)
        addGTLGrass(on: root)
        addGTLButterfly(on: root)
        addGTLStone(on: root)
        addGTLSoil(on: root)
        addGTLCloth(on: root)
        addGTLBase(on: root)
        addGTLShadow(on: root)
        polishSoftHayloftBlockMossCrestMaterials(on: root)
    }

    private static func addGTLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTLStems(on root: SCNNode) {
        if root.childNode(withName: "htGTLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTLBees(on root: SCNNode) {
        if root.childNode(withName: "htGTLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTLDew(on root: SCNNode) {
        if root.childNode(withName: "htGTLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTLStone(on root: SCNNode) {
        if root.childNode(withName: "htGTLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTLBase(on root: SCNNode) {
        if root.childNode(withName: "htGTLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
