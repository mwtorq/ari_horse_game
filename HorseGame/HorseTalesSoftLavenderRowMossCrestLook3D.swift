import SceneKit
import UIKit

/// Soft HT SoftLavenderRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLavenderRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMejBlooms(on: root)
        addMejStems(on: root)
        addMejLeaves(on: root)
        addMejBees(on: root)
        addMejDew(on: root)
        addMejGrass(on: root)
        addMejButterfly(on: root)
        addMejStone(on: root)
        addMejSoil(on: root)
        addMejCloth(on: root)
        addMejBase(on: root)
        addMejShadow(on: root)
        polishSoftLavenderRowMossCrestMaterials(on: root)
    }

    private static func addMejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLavenderRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMejStems(on root: SCNNode) {
        if root.childNode(withName: "htMejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLavenderRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLavenderRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMejBees(on root: SCNNode) {
        if root.childNode(withName: "htMejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLavenderRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMejDew(on root: SCNNode) {
        if root.childNode(withName: "htMejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLavenderRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMejGrass(on root: SCNNode) {
        if root.childNode(withName: "htMejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLavenderRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLavenderRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMejStone(on root: SCNNode) {
        if root.childNode(withName: "htMejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLavenderRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMejSoil(on root: SCNNode) {
        if root.childNode(withName: "htMejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLavenderRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMejCloth(on root: SCNNode) {
        if root.childNode(withName: "htMejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLavenderRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMejBase(on root: SCNNode) {
        if root.childNode(withName: "htMejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLavenderRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMejShadow(on root: SCNNode) {
        if root.childNode(withName: "htMejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMejShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLavenderRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLavenderRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
