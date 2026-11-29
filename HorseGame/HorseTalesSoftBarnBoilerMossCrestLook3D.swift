import SceneKit
import UIKit

/// Soft HT SoftBarnBoilerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnBoilerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPZBlooms(on: root)
        addGPZStems(on: root)
        addGPZLeaves(on: root)
        addGPZBees(on: root)
        addGPZDew(on: root)
        addGPZGrass(on: root)
        addGPZButterfly(on: root)
        addGPZStone(on: root)
        addGPZSoil(on: root)
        addGPZCloth(on: root)
        addGPZBase(on: root)
        addGPZShadow(on: root)
        polishSoftBarnBoilerMossCrestMaterials(on: root)
    }

    private static func addGPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnBoilerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPZStems(on root: SCNNode) {
        if root.childNode(withName: "htGPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnBoilerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnBoilerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPZBees(on root: SCNNode) {
        if root.childNode(withName: "htGPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnBoilerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPZDew(on root: SCNNode) {
        if root.childNode(withName: "htGPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnBoilerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnBoilerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnBoilerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPZStone(on root: SCNNode) {
        if root.childNode(withName: "htGPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnBoilerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnBoilerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnBoilerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPZBase(on root: SCNNode) {
        if root.childNode(withName: "htGPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnBoilerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnBoilerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnBoilerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
