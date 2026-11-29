import SceneKit
import UIKit

/// Soft HT SoftPicnicHamperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPicnicHamperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addObuBlooms(on: root)
        addObuStems(on: root)
        addObuLeaves(on: root)
        addObuBees(on: root)
        addObuDew(on: root)
        addObuGrass(on: root)
        addObuButterfly(on: root)
        addObuStone(on: root)
        addObuSoil(on: root)
        addObuCloth(on: root)
        addObuBase(on: root)
        addObuShadow(on: root)
        polishSoftPicnicHamperMossCrestMaterials(on: root)
    }

    private static func addObuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htObuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPicnicHamperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObuStems(on root: SCNNode) {
        if root.childNode(withName: "htObuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPicnicHamperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htObuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPicnicHamperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addObuBees(on root: SCNNode) {
        if root.childNode(withName: "htObuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPicnicHamperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObuDew(on root: SCNNode) {
        if root.childNode(withName: "htObuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPicnicHamperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addObuGrass(on root: SCNNode) {
        if root.childNode(withName: "htObuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPicnicHamperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addObuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htObuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPicnicHamperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObuStone(on root: SCNNode) {
        if root.childNode(withName: "htObuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPicnicHamperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObuSoil(on root: SCNNode) {
        if root.childNode(withName: "htObuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicnicHamperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObuCloth(on root: SCNNode) {
        if root.childNode(withName: "htObuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicnicHamperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObuBase(on root: SCNNode) {
        if root.childNode(withName: "htObuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicnicHamperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObuShadow(on root: SCNNode) {
        if root.childNode(withName: "htObuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicnicHamperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPicnicHamperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
