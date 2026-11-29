import SceneKit
import UIKit

/// Soft HT SoftTrailerBrakeControllerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerBrakeControllerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVBBlooms(on: root)
        addFVBStems(on: root)
        addFVBLeaves(on: root)
        addFVBBees(on: root)
        addFVBDew(on: root)
        addFVBGrass(on: root)
        addFVBButterfly(on: root)
        addFVBStone(on: root)
        addFVBSoil(on: root)
        addFVBCloth(on: root)
        addFVBBase(on: root)
        addFVBShadow(on: root)
        polishSoftTrailerBrakeControllerMossCrestMaterials(on: root)
    }

    private static func addFVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerBrakeControllerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVBStems(on root: SCNNode) {
        if root.childNode(withName: "htFVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerBrakeControllerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerBrakeControllerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVBBees(on root: SCNNode) {
        if root.childNode(withName: "htFVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerBrakeControllerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVBDew(on root: SCNNode) {
        if root.childNode(withName: "htFVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerBrakeControllerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerBrakeControllerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerBrakeControllerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVBStone(on root: SCNNode) {
        if root.childNode(withName: "htFVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerBrakeControllerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerBrakeControllerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerBrakeControllerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVBBase(on root: SCNNode) {
        if root.childNode(withName: "htFVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerBrakeControllerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerBrakeControllerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerBrakeControllerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
