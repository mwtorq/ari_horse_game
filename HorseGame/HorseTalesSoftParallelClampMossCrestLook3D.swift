import SceneKit
import UIKit

/// Soft HT SoftParallelClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParallelClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHGBlooms(on: root)
        addEHGStems(on: root)
        addEHGLeaves(on: root)
        addEHGBees(on: root)
        addEHGDew(on: root)
        addEHGGrass(on: root)
        addEHGButterfly(on: root)
        addEHGStone(on: root)
        addEHGSoil(on: root)
        addEHGCloth(on: root)
        addEHGBase(on: root)
        addEHGShadow(on: root)
        polishSoftParallelClampMossCrestMaterials(on: root)
    }

    private static func addEHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softParallelClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHGStems(on root: SCNNode) {
        if root.childNode(withName: "htEHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softParallelClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softParallelClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHGBees(on root: SCNNode) {
        if root.childNode(withName: "htEHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softParallelClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHGDew(on root: SCNNode) {
        if root.childNode(withName: "htEHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softParallelClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softParallelClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softParallelClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHGStone(on root: SCNNode) {
        if root.childNode(withName: "htEHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softParallelClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParallelClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParallelClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHGBase(on root: SCNNode) {
        if root.childNode(withName: "htEHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParallelClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParallelClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParallelClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
