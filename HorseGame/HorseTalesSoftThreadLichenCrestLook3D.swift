import SceneKit
import UIKit

/// Soft HT SoftThreadLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addThsBlooms(on: root)
        addThsStems(on: root)
        addThsLeaves(on: root)
        addThsBees(on: root)
        addThsDew(on: root)
        addThsGrass(on: root)
        addThsButterfly(on: root)
        addThsStone(on: root)
        addThsSoil(on: root)
        addThsCloth(on: root)
        addThsBase(on: root)
        addThsShadow(on: root)
        polishSoftThreadLichenCrestMaterials(on: root)
    }

    private static func addThsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThsStems(on root: SCNNode) {
        if root.childNode(withName: "htThsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThsBees(on root: SCNNode) {
        if root.childNode(withName: "htThsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThsDew(on root: SCNNode) {
        if root.childNode(withName: "htThsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThsGrass(on root: SCNNode) {
        if root.childNode(withName: "htThsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThsStone(on root: SCNNode) {
        if root.childNode(withName: "htThsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThsSoil(on root: SCNNode) {
        if root.childNode(withName: "htThsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThsCloth(on root: SCNNode) {
        if root.childNode(withName: "htThsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThsBase(on root: SCNNode) {
        if root.childNode(withName: "htThsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThsShadow(on root: SCNNode) {
        if root.childNode(withName: "htThsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThsShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
