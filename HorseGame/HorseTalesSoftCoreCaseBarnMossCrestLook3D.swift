import SceneKit
import UIKit

/// Soft HT SoftCoreCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYCBlooms(on: root)
        addJYCStems(on: root)
        addJYCLeaves(on: root)
        addJYCBees(on: root)
        addJYCDew(on: root)
        addJYCGrass(on: root)
        addJYCButterfly(on: root)
        addJYCStone(on: root)
        addJYCSoil(on: root)
        addJYCCloth(on: root)
        addJYCBase(on: root)
        addJYCShadow(on: root)
        polishSoftCoreCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYCStems(on root: SCNNode) {
        if root.childNode(withName: "htJYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYCBees(on root: SCNNode) {
        if root.childNode(withName: "htJYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYCDew(on root: SCNNode) {
        if root.childNode(withName: "htJYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYCStone(on root: SCNNode) {
        if root.childNode(withName: "htJYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYCBase(on root: SCNNode) {
        if root.childNode(withName: "htJYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
