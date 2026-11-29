import SceneKit
import UIKit

/// Soft HT SoftBootLegHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTGBlooms(on: root)
        addHTGStems(on: root)
        addHTGLeaves(on: root)
        addHTGBees(on: root)
        addHTGDew(on: root)
        addHTGGrass(on: root)
        addHTGButterfly(on: root)
        addHTGStone(on: root)
        addHTGSoil(on: root)
        addHTGCloth(on: root)
        addHTGBase(on: root)
        addHTGShadow(on: root)
        polishSoftBootLegHookMossCrestMaterials(on: root)
    }

    private static func addHTGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTGStems(on root: SCNNode) {
        if root.childNode(withName: "htHTGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTGBees(on root: SCNNode) {
        if root.childNode(withName: "htHTGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTGDew(on root: SCNNode) {
        if root.childNode(withName: "htHTGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTGStone(on root: SCNNode) {
        if root.childNode(withName: "htHTGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTGBase(on root: SCNNode) {
        if root.childNode(withName: "htHTGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
