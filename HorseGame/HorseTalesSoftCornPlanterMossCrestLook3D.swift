import SceneKit
import UIKit

/// Soft HT SoftCornPlanterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornPlanterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAOBlooms(on: root)
        addCAOStems(on: root)
        addCAOLeaves(on: root)
        addCAOBees(on: root)
        addCAODew(on: root)
        addCAOGrass(on: root)
        addCAOButterfly(on: root)
        addCAOStone(on: root)
        addCAOSoil(on: root)
        addCAOCloth(on: root)
        addCAOBase(on: root)
        addCAOShadow(on: root)
        polishSoftCornPlanterMossCrestMaterials(on: root)
    }

    private static func addCAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornPlanterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAOStems(on root: SCNNode) {
        if root.childNode(withName: "htCAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornPlanterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornPlanterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAOBees(on root: SCNNode) {
        if root.childNode(withName: "htCAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornPlanterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAODew(on root: SCNNode) {
        if root.childNode(withName: "htCAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornPlanterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornPlanterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornPlanterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAOStone(on root: SCNNode) {
        if root.childNode(withName: "htCAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornPlanterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornPlanterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornPlanterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAOBase(on root: SCNNode) {
        if root.childNode(withName: "htCAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornPlanterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornPlanterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornPlanterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
