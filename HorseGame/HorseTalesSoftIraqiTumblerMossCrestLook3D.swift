import SceneKit
import UIKit

/// Soft HT SoftIraqiTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIraqiTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRHBlooms(on: root)
        addBRHStems(on: root)
        addBRHLeaves(on: root)
        addBRHBees(on: root)
        addBRHDew(on: root)
        addBRHGrass(on: root)
        addBRHButterfly(on: root)
        addBRHStone(on: root)
        addBRHSoil(on: root)
        addBRHCloth(on: root)
        addBRHBase(on: root)
        addBRHShadow(on: root)
        polishSoftIraqiTumblerMossCrestMaterials(on: root)
    }

    private static func addBRHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softIraqiTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRHStems(on root: SCNNode) {
        if root.childNode(withName: "htBRHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softIraqiTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softIraqiTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRHBees(on root: SCNNode) {
        if root.childNode(withName: "htBRHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softIraqiTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRHDew(on root: SCNNode) {
        if root.childNode(withName: "htBRHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softIraqiTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softIraqiTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softIraqiTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRHStone(on root: SCNNode) {
        if root.childNode(withName: "htBRHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softIraqiTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIraqiTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIraqiTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRHBase(on root: SCNNode) {
        if root.childNode(withName: "htBRHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIraqiTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIraqiTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIraqiTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
