import SceneKit
import UIKit

/// Soft HT SoftAllPurposePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAllPurposePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUJBlooms(on: root)
        addBUJStems(on: root)
        addBUJLeaves(on: root)
        addBUJBees(on: root)
        addBUJDew(on: root)
        addBUJGrass(on: root)
        addBUJButterfly(on: root)
        addBUJStone(on: root)
        addBUJSoil(on: root)
        addBUJCloth(on: root)
        addBUJBase(on: root)
        addBUJShadow(on: root)
        polishSoftAllPurposePadMossCrestMaterials(on: root)
    }

    private static func addBUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAllPurposePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUJStems(on root: SCNNode) {
        if root.childNode(withName: "htBUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAllPurposePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAllPurposePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUJBees(on root: SCNNode) {
        if root.childNode(withName: "htBUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAllPurposePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUJDew(on root: SCNNode) {
        if root.childNode(withName: "htBUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAllPurposePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAllPurposePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAllPurposePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUJStone(on root: SCNNode) {
        if root.childNode(withName: "htBUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAllPurposePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAllPurposePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAllPurposePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUJBase(on root: SCNNode) {
        if root.childNode(withName: "htBUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAllPurposePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAllPurposePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAllPurposePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
