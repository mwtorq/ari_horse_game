import SceneKit
import UIKit

/// Soft HT SoftFrisianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrisianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSEBlooms(on: root)
        addBSEStems(on: root)
        addBSELeaves(on: root)
        addBSEBees(on: root)
        addBSEDew(on: root)
        addBSEGrass(on: root)
        addBSEButterfly(on: root)
        addBSEStone(on: root)
        addBSESoil(on: root)
        addBSECloth(on: root)
        addBSEBase(on: root)
        addBSEShadow(on: root)
        polishSoftFrisianTumblerMossCrestMaterials(on: root)
    }

    private static func addBSEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrisianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSEStems(on root: SCNNode) {
        if root.childNode(withName: "htBSEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrisianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrisianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSEBees(on root: SCNNode) {
        if root.childNode(withName: "htBSEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrisianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSEDew(on root: SCNNode) {
        if root.childNode(withName: "htBSEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrisianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrisianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrisianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSEStone(on root: SCNNode) {
        if root.childNode(withName: "htBSEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrisianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSESoil(on root: SCNNode) {
        if root.childNode(withName: "htBSESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFrisianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSECloth(on root: SCNNode) {
        if root.childNode(withName: "htBSECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFrisianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSEBase(on root: SCNNode) {
        if root.childNode(withName: "htBSEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFrisianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFrisianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrisianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
