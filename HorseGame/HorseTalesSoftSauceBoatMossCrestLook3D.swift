import SceneKit
import UIKit

/// Soft HT SoftSauceBoatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSauceBoatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXCBlooms(on: root)
        addDXCStems(on: root)
        addDXCLeaves(on: root)
        addDXCBees(on: root)
        addDXCDew(on: root)
        addDXCGrass(on: root)
        addDXCButterfly(on: root)
        addDXCStone(on: root)
        addDXCSoil(on: root)
        addDXCCloth(on: root)
        addDXCBase(on: root)
        addDXCShadow(on: root)
        polishSoftSauceBoatMossCrestMaterials(on: root)
    }

    private static func addDXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSauceBoatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXCStems(on root: SCNNode) {
        if root.childNode(withName: "htDXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSauceBoatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSauceBoatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXCBees(on root: SCNNode) {
        if root.childNode(withName: "htDXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSauceBoatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXCDew(on root: SCNNode) {
        if root.childNode(withName: "htDXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSauceBoatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSauceBoatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSauceBoatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXCStone(on root: SCNNode) {
        if root.childNode(withName: "htDXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSauceBoatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSauceBoatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSauceBoatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXCBase(on root: SCNNode) {
        if root.childNode(withName: "htDXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSauceBoatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSauceBoatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSauceBoatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
