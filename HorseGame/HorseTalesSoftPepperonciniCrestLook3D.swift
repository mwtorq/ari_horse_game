import SceneKit
import UIKit

/// Soft HT SoftPepperonciniCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPepperonciniCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEmnBlooms(on: root)
        addEmnStems(on: root)
        addEmnLeaves(on: root)
        addEmnBees(on: root)
        addEmnDew(on: root)
        addEmnGrass(on: root)
        addEmnButterfly(on: root)
        addEmnStone(on: root)
        addEmnSoil(on: root)
        addEmnCloth(on: root)
        addEmnBase(on: root)
        addEmnShadow(on: root)
        polishSoftPepperonciniCrestMaterials(on: root)
    }

    private static func addEmnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEmnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPepperonciniCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmnStems(on root: SCNNode) {
        if root.childNode(withName: "htEmnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPepperonciniCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEmnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPepperonciniCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEmnBees(on root: SCNNode) {
        if root.childNode(withName: "htEmnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPepperonciniCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmnDew(on root: SCNNode) {
        if root.childNode(withName: "htEmnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPepperonciniCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEmnGrass(on root: SCNNode) {
        if root.childNode(withName: "htEmnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPepperonciniCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEmnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEmnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPepperonciniCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmnStone(on root: SCNNode) {
        if root.childNode(withName: "htEmnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPepperonciniCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmnSoil(on root: SCNNode) {
        if root.childNode(withName: "htEmnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPepperonciniCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmnCloth(on root: SCNNode) {
        if root.childNode(withName: "htEmnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPepperonciniCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmnBase(on root: SCNNode) {
        if root.childNode(withName: "htEmnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPepperonciniCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmnShadow(on root: SCNNode) {
        if root.childNode(withName: "htEmnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmnShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPepperonciniCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPepperonciniCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
