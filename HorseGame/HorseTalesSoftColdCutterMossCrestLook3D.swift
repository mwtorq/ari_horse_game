import SceneKit
import UIKit

/// Soft HT SoftColdCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColdCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCOBlooms(on: root)
        addCCOStems(on: root)
        addCCOLeaves(on: root)
        addCCOBees(on: root)
        addCCODew(on: root)
        addCCOGrass(on: root)
        addCCOButterfly(on: root)
        addCCOStone(on: root)
        addCCOSoil(on: root)
        addCCOCloth(on: root)
        addCCOBase(on: root)
        addCCOShadow(on: root)
        polishSoftColdCutterMossCrestMaterials(on: root)
    }

    private static func addCCOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softColdCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCOStems(on root: SCNNode) {
        if root.childNode(withName: "htCCOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softColdCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softColdCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCOBees(on root: SCNNode) {
        if root.childNode(withName: "htCCOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softColdCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCODew(on root: SCNNode) {
        if root.childNode(withName: "htCCODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softColdCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softColdCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softColdCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCOStone(on root: SCNNode) {
        if root.childNode(withName: "htCCOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softColdCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColdCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColdCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCOBase(on root: SCNNode) {
        if root.childNode(withName: "htCCOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColdCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColdCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColdCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
