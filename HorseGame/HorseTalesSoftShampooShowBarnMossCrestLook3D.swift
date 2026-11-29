import SceneKit
import UIKit

/// Soft HT SoftShampooShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShampooShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGATBlooms(on: root)
        addGATStems(on: root)
        addGATLeaves(on: root)
        addGATBees(on: root)
        addGATDew(on: root)
        addGATGrass(on: root)
        addGATButterfly(on: root)
        addGATStone(on: root)
        addGATSoil(on: root)
        addGATCloth(on: root)
        addGATBase(on: root)
        addGATShadow(on: root)
        polishSoftShampooShowBarnMossCrestMaterials(on: root)
    }

    private static func addGATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShampooShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGATStems(on root: SCNNode) {
        if root.childNode(withName: "htGATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShampooShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShampooShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGATBees(on root: SCNNode) {
        if root.childNode(withName: "htGATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShampooShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGATDew(on root: SCNNode) {
        if root.childNode(withName: "htGATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShampooShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGATGrass(on root: SCNNode) {
        if root.childNode(withName: "htGATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShampooShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShampooShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGATStone(on root: SCNNode) {
        if root.childNode(withName: "htGATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShampooShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGATSoil(on root: SCNNode) {
        if root.childNode(withName: "htGATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShampooShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGATCloth(on root: SCNNode) {
        if root.childNode(withName: "htGATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShampooShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGATBase(on root: SCNNode) {
        if root.childNode(withName: "htGATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShampooShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGATShadow(on root: SCNNode) {
        if root.childNode(withName: "htGATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGATShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShampooShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShampooShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
