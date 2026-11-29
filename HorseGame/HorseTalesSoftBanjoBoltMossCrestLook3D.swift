import SceneKit
import UIKit

/// Soft HT SoftBanjoBoltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBanjoBoltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSGBlooms(on: root)
        addCSGStems(on: root)
        addCSGLeaves(on: root)
        addCSGBees(on: root)
        addCSGDew(on: root)
        addCSGGrass(on: root)
        addCSGButterfly(on: root)
        addCSGStone(on: root)
        addCSGSoil(on: root)
        addCSGCloth(on: root)
        addCSGBase(on: root)
        addCSGShadow(on: root)
        polishSoftBanjoBoltMossCrestMaterials(on: root)
    }

    private static func addCSGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBanjoBoltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSGStems(on root: SCNNode) {
        if root.childNode(withName: "htCSGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBanjoBoltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBanjoBoltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSGBees(on root: SCNNode) {
        if root.childNode(withName: "htCSGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBanjoBoltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSGDew(on root: SCNNode) {
        if root.childNode(withName: "htCSGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBanjoBoltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBanjoBoltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBanjoBoltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSGStone(on root: SCNNode) {
        if root.childNode(withName: "htCSGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBanjoBoltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBanjoBoltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBanjoBoltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSGBase(on root: SCNNode) {
        if root.childNode(withName: "htCSGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBanjoBoltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBanjoBoltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBanjoBoltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
