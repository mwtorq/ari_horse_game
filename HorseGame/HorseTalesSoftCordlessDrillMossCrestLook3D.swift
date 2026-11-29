import SceneKit
import UIKit

/// Soft HT SoftCordlessDrillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCordlessDrillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVGBlooms(on: root)
        addCVGStems(on: root)
        addCVGLeaves(on: root)
        addCVGBees(on: root)
        addCVGDew(on: root)
        addCVGGrass(on: root)
        addCVGButterfly(on: root)
        addCVGStone(on: root)
        addCVGSoil(on: root)
        addCVGCloth(on: root)
        addCVGBase(on: root)
        addCVGShadow(on: root)
        polishSoftCordlessDrillMossCrestMaterials(on: root)
    }

    private static func addCVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCordlessDrillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVGStems(on root: SCNNode) {
        if root.childNode(withName: "htCVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCordlessDrillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCordlessDrillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVGBees(on root: SCNNode) {
        if root.childNode(withName: "htCVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCordlessDrillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVGDew(on root: SCNNode) {
        if root.childNode(withName: "htCVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCordlessDrillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCordlessDrillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCordlessDrillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVGStone(on root: SCNNode) {
        if root.childNode(withName: "htCVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCordlessDrillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCordlessDrillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCordlessDrillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVGBase(on root: SCNNode) {
        if root.childNode(withName: "htCVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCordlessDrillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCordlessDrillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCordlessDrillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
