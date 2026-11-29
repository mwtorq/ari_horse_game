import SceneKit
import UIKit

/// Soft HT SoftStileStepMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStileStepMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXweBlooms(on: root)
        addXweStems(on: root)
        addXweLeaves(on: root)
        addXweBees(on: root)
        addXweDew(on: root)
        addXweGrass(on: root)
        addXweButterfly(on: root)
        addXweStone(on: root)
        addXweSoil(on: root)
        addXweCloth(on: root)
        addXweBase(on: root)
        addXweShadow(on: root)
        polishSoftStileStepMossCrestMaterials(on: root)
    }

    private static func addXweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStileStepMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXweStems(on root: SCNNode) {
        if root.childNode(withName: "htXweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStileStepMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStileStepMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXweBees(on root: SCNNode) {
        if root.childNode(withName: "htXweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStileStepMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXweDew(on root: SCNNode) {
        if root.childNode(withName: "htXweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStileStepMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXweGrass(on root: SCNNode) {
        if root.childNode(withName: "htXweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStileStepMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStileStepMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXweStone(on root: SCNNode) {
        if root.childNode(withName: "htXweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStileStepMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXweSoil(on root: SCNNode) {
        if root.childNode(withName: "htXweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStileStepMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXweCloth(on root: SCNNode) {
        if root.childNode(withName: "htXweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStileStepMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXweBase(on root: SCNNode) {
        if root.childNode(withName: "htXweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStileStepMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXweShadow(on root: SCNNode) {
        if root.childNode(withName: "htXweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXweShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStileStepMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStileStepMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
