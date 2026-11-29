import SceneKit
import UIKit

/// Soft HT SoftSaddleClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCVBlooms(on: root)
        addBCVStems(on: root)
        addBCVLeaves(on: root)
        addBCVBees(on: root)
        addBCVDew(on: root)
        addBCVGrass(on: root)
        addBCVButterfly(on: root)
        addBCVStone(on: root)
        addBCVSoil(on: root)
        addBCVCloth(on: root)
        addBCVBase(on: root)
        addBCVShadow(on: root)
        polishSoftSaddleClothMossCrestMaterials(on: root)
    }

    private static func addBCVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCVStems(on root: SCNNode) {
        if root.childNode(withName: "htBCVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCVBees(on root: SCNNode) {
        if root.childNode(withName: "htBCVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCVDew(on root: SCNNode) {
        if root.childNode(withName: "htBCVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCVStone(on root: SCNNode) {
        if root.childNode(withName: "htBCVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCVBase(on root: SCNNode) {
        if root.childNode(withName: "htBCVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
