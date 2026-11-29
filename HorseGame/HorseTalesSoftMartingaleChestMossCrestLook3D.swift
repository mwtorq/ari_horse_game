import SceneKit
import UIKit

/// Soft HT SoftMartingaleChestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleChestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYOBlooms(on: root)
        addHYOStems(on: root)
        addHYOLeaves(on: root)
        addHYOBees(on: root)
        addHYODew(on: root)
        addHYOGrass(on: root)
        addHYOButterfly(on: root)
        addHYOStone(on: root)
        addHYOSoil(on: root)
        addHYOCloth(on: root)
        addHYOBase(on: root)
        addHYOShadow(on: root)
        polishSoftMartingaleChestMossCrestMaterials(on: root)
    }

    private static func addHYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleChestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYOStems(on root: SCNNode) {
        if root.childNode(withName: "htHYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleChestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleChestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYOBees(on root: SCNNode) {
        if root.childNode(withName: "htHYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleChestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYODew(on root: SCNNode) {
        if root.childNode(withName: "htHYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleChestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleChestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleChestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYOStone(on root: SCNNode) {
        if root.childNode(withName: "htHYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleChestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleChestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleChestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYOBase(on root: SCNNode) {
        if root.childNode(withName: "htHYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleChestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleChestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleChestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
