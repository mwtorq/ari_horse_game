import SceneKit
import UIKit

/// Soft HT SoftCarbideBurrMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarbideBurrMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKYBlooms(on: root)
        addEKYStems(on: root)
        addEKYLeaves(on: root)
        addEKYBees(on: root)
        addEKYDew(on: root)
        addEKYGrass(on: root)
        addEKYButterfly(on: root)
        addEKYStone(on: root)
        addEKYSoil(on: root)
        addEKYCloth(on: root)
        addEKYBase(on: root)
        addEKYShadow(on: root)
        polishSoftCarbideBurrMossCrestMaterials(on: root)
    }

    private static func addEKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarbideBurrMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKYStems(on root: SCNNode) {
        if root.childNode(withName: "htEKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarbideBurrMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarbideBurrMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKYBees(on root: SCNNode) {
        if root.childNode(withName: "htEKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarbideBurrMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKYDew(on root: SCNNode) {
        if root.childNode(withName: "htEKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarbideBurrMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarbideBurrMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarbideBurrMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKYStone(on root: SCNNode) {
        if root.childNode(withName: "htEKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarbideBurrMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarbideBurrMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarbideBurrMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKYBase(on root: SCNNode) {
        if root.childNode(withName: "htEKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarbideBurrMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarbideBurrMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarbideBurrMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
