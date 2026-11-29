import SceneKit
import UIKit

/// Soft HT SoftCoolerCampBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolerCampBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVMBlooms(on: root)
        addFVMStems(on: root)
        addFVMLeaves(on: root)
        addFVMBees(on: root)
        addFVMDew(on: root)
        addFVMGrass(on: root)
        addFVMButterfly(on: root)
        addFVMStone(on: root)
        addFVMSoil(on: root)
        addFVMCloth(on: root)
        addFVMBase(on: root)
        addFVMShadow(on: root)
        polishSoftCoolerCampBarnMossCrestMaterials(on: root)
    }

    private static func addFVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolerCampBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVMStems(on root: SCNNode) {
        if root.childNode(withName: "htFVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolerCampBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolerCampBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVMBees(on root: SCNNode) {
        if root.childNode(withName: "htFVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolerCampBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVMDew(on root: SCNNode) {
        if root.childNode(withName: "htFVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolerCampBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolerCampBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolerCampBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVMStone(on root: SCNNode) {
        if root.childNode(withName: "htFVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolerCampBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoolerCampBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoolerCampBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVMBase(on root: SCNNode) {
        if root.childNode(withName: "htFVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoolerCampBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoolerCampBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolerCampBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
