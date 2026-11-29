import SceneKit
import UIKit

/// Soft HT SoftRosemaryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosemaryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOejBlooms(on: root)
        addOejStems(on: root)
        addOejLeaves(on: root)
        addOejBees(on: root)
        addOejDew(on: root)
        addOejGrass(on: root)
        addOejButterfly(on: root)
        addOejStone(on: root)
        addOejSoil(on: root)
        addOejCloth(on: root)
        addOejBase(on: root)
        addOejShadow(on: root)
        polishSoftRosemaryMossCrestMaterials(on: root)
    }

    private static func addOejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosemaryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOejStems(on root: SCNNode) {
        if root.childNode(withName: "htOejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosemaryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosemaryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOejBees(on root: SCNNode) {
        if root.childNode(withName: "htOejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosemaryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOejDew(on root: SCNNode) {
        if root.childNode(withName: "htOejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosemaryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOejGrass(on root: SCNNode) {
        if root.childNode(withName: "htOejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosemaryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosemaryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOejStone(on root: SCNNode) {
        if root.childNode(withName: "htOejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosemaryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOejSoil(on root: SCNNode) {
        if root.childNode(withName: "htOejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosemaryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOejCloth(on root: SCNNode) {
        if root.childNode(withName: "htOejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosemaryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOejBase(on root: SCNNode) {
        if root.childNode(withName: "htOejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosemaryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOejShadow(on root: SCNNode) {
        if root.childNode(withName: "htOejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOejShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosemaryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosemaryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
