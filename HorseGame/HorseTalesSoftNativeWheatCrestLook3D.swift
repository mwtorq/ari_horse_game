import SceneKit
import UIKit

/// Soft HT SoftNativeWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNativeWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNtwBlooms(on: root)
        addNtwStems(on: root)
        addNtwLeaves(on: root)
        addNtwBees(on: root)
        addNtwDew(on: root)
        addNtwGrass(on: root)
        addNtwButterfly(on: root)
        addNtwStone(on: root)
        addNtwSoil(on: root)
        addNtwCloth(on: root)
        addNtwBase(on: root)
        addNtwShadow(on: root)
        polishSoftNativeWheatCrestMaterials(on: root)
    }

    private static func addNtwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNativeWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtwStems(on root: SCNNode) {
        if root.childNode(withName: "htNtwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNativeWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNativeWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtwBees(on root: SCNNode) {
        if root.childNode(withName: "htNtwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNativeWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtwDew(on root: SCNNode) {
        if root.childNode(withName: "htNtwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNativeWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNativeWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNativeWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtwStone(on root: SCNNode) {
        if root.childNode(withName: "htNtwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNativeWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNativeWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNativeWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtwBase(on root: SCNNode) {
        if root.childNode(withName: "htNtwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNativeWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNativeWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNativeWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
