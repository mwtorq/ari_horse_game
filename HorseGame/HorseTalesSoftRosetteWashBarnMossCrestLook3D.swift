import SceneKit
import UIKit

/// Soft HT SoftRosetteWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISCBlooms(on: root)
        addISCStems(on: root)
        addISCLeaves(on: root)
        addISCBees(on: root)
        addISCDew(on: root)
        addISCGrass(on: root)
        addISCButterfly(on: root)
        addISCStone(on: root)
        addISCSoil(on: root)
        addISCCloth(on: root)
        addISCBase(on: root)
        addISCShadow(on: root)
        polishSoftRosetteWashBarnMossCrestMaterials(on: root)
    }

    private static func addISCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISCStems(on root: SCNNode) {
        if root.childNode(withName: "htISCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISCBees(on root: SCNNode) {
        if root.childNode(withName: "htISCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISCDew(on root: SCNNode) {
        if root.childNode(withName: "htISCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISCGrass(on root: SCNNode) {
        if root.childNode(withName: "htISCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISCStone(on root: SCNNode) {
        if root.childNode(withName: "htISCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISCSoil(on root: SCNNode) {
        if root.childNode(withName: "htISCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISCCloth(on root: SCNNode) {
        if root.childNode(withName: "htISCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISCBase(on root: SCNNode) {
        if root.childNode(withName: "htISCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISCShadow(on root: SCNNode) {
        if root.childNode(withName: "htISCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
