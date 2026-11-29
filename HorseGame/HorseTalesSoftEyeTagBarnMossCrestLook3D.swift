import SceneKit
import UIKit

/// Soft HT SoftEyeTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFCBlooms(on: root)
        addKFCStems(on: root)
        addKFCLeaves(on: root)
        addKFCBees(on: root)
        addKFCDew(on: root)
        addKFCGrass(on: root)
        addKFCButterfly(on: root)
        addKFCStone(on: root)
        addKFCSoil(on: root)
        addKFCCloth(on: root)
        addKFCBase(on: root)
        addKFCShadow(on: root)
        polishSoftEyeTagBarnMossCrestMaterials(on: root)
    }

    private static func addKFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFCStems(on root: SCNNode) {
        if root.childNode(withName: "htKFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFCBees(on root: SCNNode) {
        if root.childNode(withName: "htKFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFCDew(on root: SCNNode) {
        if root.childNode(withName: "htKFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFCStone(on root: SCNNode) {
        if root.childNode(withName: "htKFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEyeTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEyeTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFCBase(on root: SCNNode) {
        if root.childNode(withName: "htKFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEyeTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEyeTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
