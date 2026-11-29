import SceneKit
import UIKit

/// Soft HT SoftQuailCoveyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuailCoveyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCiqBlooms(on: root)
        addCiqStems(on: root)
        addCiqLeaves(on: root)
        addCiqBees(on: root)
        addCiqDew(on: root)
        addCiqGrass(on: root)
        addCiqButterfly(on: root)
        addCiqStone(on: root)
        addCiqSoil(on: root)
        addCiqCloth(on: root)
        addCiqBase(on: root)
        addCiqShadow(on: root)
        polishSoftQuailCoveyMossCrestMaterials(on: root)
    }

    private static func addCiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuailCoveyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiqStems(on root: SCNNode) {
        if root.childNode(withName: "htCiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuailCoveyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuailCoveyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCiqBees(on root: SCNNode) {
        if root.childNode(withName: "htCiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuailCoveyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiqDew(on root: SCNNode) {
        if root.childNode(withName: "htCiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuailCoveyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuailCoveyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuailCoveyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiqStone(on root: SCNNode) {
        if root.childNode(withName: "htCiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuailCoveyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softQuailCoveyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softQuailCoveyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiqBase(on root: SCNNode) {
        if root.childNode(withName: "htCiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softQuailCoveyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softQuailCoveyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuailCoveyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
