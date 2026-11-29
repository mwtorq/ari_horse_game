import SceneKit
import UIKit

/// Soft HT SoftLibyanTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLibyanTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRNBlooms(on: root)
        addBRNStems(on: root)
        addBRNLeaves(on: root)
        addBRNBees(on: root)
        addBRNDew(on: root)
        addBRNGrass(on: root)
        addBRNButterfly(on: root)
        addBRNStone(on: root)
        addBRNSoil(on: root)
        addBRNCloth(on: root)
        addBRNBase(on: root)
        addBRNShadow(on: root)
        polishSoftLibyanTumblerMossCrestMaterials(on: root)
    }

    private static func addBRNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLibyanTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRNStems(on root: SCNNode) {
        if root.childNode(withName: "htBRNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLibyanTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLibyanTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRNBees(on root: SCNNode) {
        if root.childNode(withName: "htBRNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLibyanTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRNDew(on root: SCNNode) {
        if root.childNode(withName: "htBRNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLibyanTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLibyanTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLibyanTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRNStone(on root: SCNNode) {
        if root.childNode(withName: "htBRNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLibyanTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLibyanTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLibyanTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRNBase(on root: SCNNode) {
        if root.childNode(withName: "htBRNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLibyanTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLibyanTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLibyanTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
