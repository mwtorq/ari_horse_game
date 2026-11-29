import SceneKit
import UIKit

/// Soft HT SoftBlanketHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQGBlooms(on: root)
        addHQGStems(on: root)
        addHQGLeaves(on: root)
        addHQGBees(on: root)
        addHQGDew(on: root)
        addHQGGrass(on: root)
        addHQGButterfly(on: root)
        addHQGStone(on: root)
        addHQGSoil(on: root)
        addHQGCloth(on: root)
        addHQGBase(on: root)
        addHQGShadow(on: root)
        polishSoftBlanketHookMossCrestMaterials(on: root)
    }

    private static func addHQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQGStems(on root: SCNNode) {
        if root.childNode(withName: "htHQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQGBees(on root: SCNNode) {
        if root.childNode(withName: "htHQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQGDew(on root: SCNNode) {
        if root.childNode(withName: "htHQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQGStone(on root: SCNNode) {
        if root.childNode(withName: "htHQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQGBase(on root: SCNNode) {
        if root.childNode(withName: "htHQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
