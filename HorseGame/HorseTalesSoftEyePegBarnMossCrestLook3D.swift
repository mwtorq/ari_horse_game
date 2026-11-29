import SceneKit
import UIKit

/// Soft HT SoftEyePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFGBlooms(on: root)
        addKFGStems(on: root)
        addKFGLeaves(on: root)
        addKFGBees(on: root)
        addKFGDew(on: root)
        addKFGGrass(on: root)
        addKFGButterfly(on: root)
        addKFGStone(on: root)
        addKFGSoil(on: root)
        addKFGCloth(on: root)
        addKFGBase(on: root)
        addKFGShadow(on: root)
        polishSoftEyePegBarnMossCrestMaterials(on: root)
    }

    private static func addKFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFGStems(on root: SCNNode) {
        if root.childNode(withName: "htKFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFGBees(on root: SCNNode) {
        if root.childNode(withName: "htKFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFGDew(on root: SCNNode) {
        if root.childNode(withName: "htKFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFGStone(on root: SCNNode) {
        if root.childNode(withName: "htKFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFGBase(on root: SCNNode) {
        if root.childNode(withName: "htKFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
