import SceneKit
import UIKit

/// Soft HT SoftRoadStudMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoadStudMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFGBlooms(on: root)
        addCFGStems(on: root)
        addCFGLeaves(on: root)
        addCFGBees(on: root)
        addCFGDew(on: root)
        addCFGGrass(on: root)
        addCFGButterfly(on: root)
        addCFGStone(on: root)
        addCFGSoil(on: root)
        addCFGCloth(on: root)
        addCFGBase(on: root)
        addCFGShadow(on: root)
        polishSoftRoadStudMossCrestMaterials(on: root)
    }

    private static func addCFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoadStudMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFGStems(on root: SCNNode) {
        if root.childNode(withName: "htCFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoadStudMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoadStudMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFGBees(on root: SCNNode) {
        if root.childNode(withName: "htCFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoadStudMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFGDew(on root: SCNNode) {
        if root.childNode(withName: "htCFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoadStudMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoadStudMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoadStudMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFGStone(on root: SCNNode) {
        if root.childNode(withName: "htCFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoadStudMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoadStudMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoadStudMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFGBase(on root: SCNNode) {
        if root.childNode(withName: "htCFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoadStudMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoadStudMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoadStudMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
