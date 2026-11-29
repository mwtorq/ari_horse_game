import SceneKit
import UIKit

/// Soft HT SoftInjectorCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInjectorCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDYBlooms(on: root)
        addEDYStems(on: root)
        addEDYLeaves(on: root)
        addEDYBees(on: root)
        addEDYDew(on: root)
        addEDYGrass(on: root)
        addEDYButterfly(on: root)
        addEDYStone(on: root)
        addEDYSoil(on: root)
        addEDYCloth(on: root)
        addEDYBase(on: root)
        addEDYShadow(on: root)
        polishSoftInjectorCleanerMossCrestMaterials(on: root)
    }

    private static func addEDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softInjectorCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDYStems(on root: SCNNode) {
        if root.childNode(withName: "htEDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softInjectorCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softInjectorCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDYBees(on root: SCNNode) {
        if root.childNode(withName: "htEDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softInjectorCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDYDew(on root: SCNNode) {
        if root.childNode(withName: "htEDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softInjectorCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softInjectorCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softInjectorCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDYStone(on root: SCNNode) {
        if root.childNode(withName: "htEDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softInjectorCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInjectorCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInjectorCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDYBase(on root: SCNNode) {
        if root.childNode(withName: "htEDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInjectorCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInjectorCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInjectorCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
