import SceneKit
import UIKit

/// Soft HT SoftIranianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIranianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRGBlooms(on: root)
        addBRGStems(on: root)
        addBRGLeaves(on: root)
        addBRGBees(on: root)
        addBRGDew(on: root)
        addBRGGrass(on: root)
        addBRGButterfly(on: root)
        addBRGStone(on: root)
        addBRGSoil(on: root)
        addBRGCloth(on: root)
        addBRGBase(on: root)
        addBRGShadow(on: root)
        polishSoftIranianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIranianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRGStems(on root: SCNNode) {
        if root.childNode(withName: "htBRGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIranianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIranianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRGBees(on root: SCNNode) {
        if root.childNode(withName: "htBRGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIranianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRGDew(on root: SCNNode) {
        if root.childNode(withName: "htBRGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIranianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIranianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIranianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRGStone(on root: SCNNode) {
        if root.childNode(withName: "htBRGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIranianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIranianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIranianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRGBase(on root: SCNNode) {
        if root.childNode(withName: "htBRGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIranianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIranianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIranianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
