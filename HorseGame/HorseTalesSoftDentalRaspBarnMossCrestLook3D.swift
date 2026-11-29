import SceneKit
import UIKit

/// Soft HT SoftDentalRaspBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalRaspBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGECBlooms(on: root)
        addGECStems(on: root)
        addGECLeaves(on: root)
        addGECBees(on: root)
        addGECDew(on: root)
        addGECGrass(on: root)
        addGECButterfly(on: root)
        addGECStone(on: root)
        addGECSoil(on: root)
        addGECCloth(on: root)
        addGECBase(on: root)
        addGECShadow(on: root)
        polishSoftDentalRaspBarnMossCrestMaterials(on: root)
    }

    private static func addGECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalRaspBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGECStems(on root: SCNNode) {
        if root.childNode(withName: "htGECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalRaspBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalRaspBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGECBees(on root: SCNNode) {
        if root.childNode(withName: "htGECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalRaspBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGECDew(on root: SCNNode) {
        if root.childNode(withName: "htGECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalRaspBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGECGrass(on root: SCNNode) {
        if root.childNode(withName: "htGECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalRaspBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalRaspBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGECStone(on root: SCNNode) {
        if root.childNode(withName: "htGECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalRaspBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGECSoil(on root: SCNNode) {
        if root.childNode(withName: "htGECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDentalRaspBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGECCloth(on root: SCNNode) {
        if root.childNode(withName: "htGECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDentalRaspBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGECBase(on root: SCNNode) {
        if root.childNode(withName: "htGECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDentalRaspBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGECShadow(on root: SCNNode) {
        if root.childNode(withName: "htGECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGECShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDentalRaspBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalRaspBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
