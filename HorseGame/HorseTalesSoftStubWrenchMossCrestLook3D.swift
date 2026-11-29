import SceneKit
import UIKit

/// Soft HT SoftStubWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStubWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWLBlooms(on: root)
        addCWLStems(on: root)
        addCWLLeaves(on: root)
        addCWLBees(on: root)
        addCWLDew(on: root)
        addCWLGrass(on: root)
        addCWLButterfly(on: root)
        addCWLStone(on: root)
        addCWLSoil(on: root)
        addCWLCloth(on: root)
        addCWLBase(on: root)
        addCWLShadow(on: root)
        polishSoftStubWrenchMossCrestMaterials(on: root)
    }

    private static func addCWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStubWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWLStems(on root: SCNNode) {
        if root.childNode(withName: "htCWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStubWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStubWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWLBees(on root: SCNNode) {
        if root.childNode(withName: "htCWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStubWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWLDew(on root: SCNNode) {
        if root.childNode(withName: "htCWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStubWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStubWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStubWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWLStone(on root: SCNNode) {
        if root.childNode(withName: "htCWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStubWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStubWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStubWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWLBase(on root: SCNNode) {
        if root.childNode(withName: "htCWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStubWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWLShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStubWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStubWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
