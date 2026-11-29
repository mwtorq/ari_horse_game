import SceneKit
import UIKit

/// Soft HT SoftFoamPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoamPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDGBlooms(on: root)
        addBDGStems(on: root)
        addBDGLeaves(on: root)
        addBDGBees(on: root)
        addBDGDew(on: root)
        addBDGGrass(on: root)
        addBDGButterfly(on: root)
        addBDGStone(on: root)
        addBDGSoil(on: root)
        addBDGCloth(on: root)
        addBDGBase(on: root)
        addBDGShadow(on: root)
        polishSoftFoamPadMossCrestMaterials(on: root)
    }

    private static func addBDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoamPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDGStems(on root: SCNNode) {
        if root.childNode(withName: "htBDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoamPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoamPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDGBees(on root: SCNNode) {
        if root.childNode(withName: "htBDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoamPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDGDew(on root: SCNNode) {
        if root.childNode(withName: "htBDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoamPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoamPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoamPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDGStone(on root: SCNNode) {
        if root.childNode(withName: "htBDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoamPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFoamPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFoamPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDGBase(on root: SCNNode) {
        if root.childNode(withName: "htBDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFoamPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFoamPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoamPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
