import SceneKit
import UIKit

/// Soft HT SoftPistachioRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPistachioRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALLBlooms(on: root)
        addALLStems(on: root)
        addALLLeaves(on: root)
        addALLBees(on: root)
        addALLDew(on: root)
        addALLGrass(on: root)
        addALLButterfly(on: root)
        addALLStone(on: root)
        addALLSoil(on: root)
        addALLCloth(on: root)
        addALLBase(on: root)
        addALLShadow(on: root)
        polishSoftPistachioRowMossCrestMaterials(on: root)
    }

    private static func addALLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPistachioRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALLStems(on root: SCNNode) {
        if root.childNode(withName: "htALLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPistachioRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPistachioRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALLBees(on root: SCNNode) {
        if root.childNode(withName: "htALLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPistachioRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALLDew(on root: SCNNode) {
        if root.childNode(withName: "htALLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPistachioRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALLGrass(on root: SCNNode) {
        if root.childNode(withName: "htALLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPistachioRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPistachioRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALLStone(on root: SCNNode) {
        if root.childNode(withName: "htALLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPistachioRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALLSoil(on root: SCNNode) {
        if root.childNode(withName: "htALLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPistachioRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALLCloth(on root: SCNNode) {
        if root.childNode(withName: "htALLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPistachioRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALLBase(on root: SCNNode) {
        if root.childNode(withName: "htALLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPistachioRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALLShadow(on root: SCNNode) {
        if root.childNode(withName: "htALLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPistachioRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPistachioRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
