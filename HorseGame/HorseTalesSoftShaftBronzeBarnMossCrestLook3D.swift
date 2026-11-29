import SceneKit
import UIKit

/// Soft HT SoftShaftBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFYBlooms(on: root)
        addKFYStems(on: root)
        addKFYLeaves(on: root)
        addKFYBees(on: root)
        addKFYDew(on: root)
        addKFYGrass(on: root)
        addKFYButterfly(on: root)
        addKFYStone(on: root)
        addKFYSoil(on: root)
        addKFYCloth(on: root)
        addKFYBase(on: root)
        addKFYShadow(on: root)
        polishSoftShaftBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFYStems(on root: SCNNode) {
        if root.childNode(withName: "htKFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFYBees(on root: SCNNode) {
        if root.childNode(withName: "htKFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFYDew(on root: SCNNode) {
        if root.childNode(withName: "htKFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFYStone(on root: SCNNode) {
        if root.childNode(withName: "htKFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFYBase(on root: SCNNode) {
        if root.childNode(withName: "htKFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
