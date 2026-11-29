import SceneKit
import UIKit

/// Soft HT SoftMilkVetchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkVetchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAATBlooms(on: root)
        addAATStems(on: root)
        addAATLeaves(on: root)
        addAATBees(on: root)
        addAATDew(on: root)
        addAATGrass(on: root)
        addAATButterfly(on: root)
        addAATStone(on: root)
        addAATSoil(on: root)
        addAATCloth(on: root)
        addAATBase(on: root)
        addAATShadow(on: root)
        polishSoftMilkVetchMossCrestMaterials(on: root)
    }

    private static func addAATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkVetchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAATStems(on root: SCNNode) {
        if root.childNode(withName: "htAATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkVetchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkVetchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAATBees(on root: SCNNode) {
        if root.childNode(withName: "htAATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkVetchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAATDew(on root: SCNNode) {
        if root.childNode(withName: "htAATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkVetchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAATGrass(on root: SCNNode) {
        if root.childNode(withName: "htAATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkVetchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkVetchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAATStone(on root: SCNNode) {
        if root.childNode(withName: "htAATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkVetchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAATSoil(on root: SCNNode) {
        if root.childNode(withName: "htAATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkVetchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAATCloth(on root: SCNNode) {
        if root.childNode(withName: "htAATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkVetchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAATBase(on root: SCNNode) {
        if root.childNode(withName: "htAATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkVetchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAATShadow(on root: SCNNode) {
        if root.childNode(withName: "htAATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAATShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkVetchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkVetchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
