import SceneKit
import UIKit

/// Soft HT SoftHempRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHempRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFLBlooms(on: root)
        addAFLStems(on: root)
        addAFLLeaves(on: root)
        addAFLBees(on: root)
        addAFLDew(on: root)
        addAFLGrass(on: root)
        addAFLButterfly(on: root)
        addAFLStone(on: root)
        addAFLSoil(on: root)
        addAFLCloth(on: root)
        addAFLBase(on: root)
        addAFLShadow(on: root)
        polishSoftHempRowMossCrestMaterials(on: root)
    }

    private static func addAFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHempRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFLStems(on root: SCNNode) {
        if root.childNode(withName: "htAFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHempRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHempRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFLBees(on root: SCNNode) {
        if root.childNode(withName: "htAFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHempRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFLDew(on root: SCNNode) {
        if root.childNode(withName: "htAFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHempRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHempRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHempRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFLStone(on root: SCNNode) {
        if root.childNode(withName: "htAFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHempRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHempRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHempRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFLBase(on root: SCNNode) {
        if root.childNode(withName: "htAFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHempRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHempRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHempRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
