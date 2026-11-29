import SceneKit
import UIKit

/// Soft HT SoftHoseBibMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseBibMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVLBlooms(on: root)
        addAVLStems(on: root)
        addAVLLeaves(on: root)
        addAVLBees(on: root)
        addAVLDew(on: root)
        addAVLGrass(on: root)
        addAVLButterfly(on: root)
        addAVLStone(on: root)
        addAVLSoil(on: root)
        addAVLCloth(on: root)
        addAVLBase(on: root)
        addAVLShadow(on: root)
        polishSoftHoseBibMossCrestMaterials(on: root)
    }

    private static func addAVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseBibMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVLStems(on root: SCNNode) {
        if root.childNode(withName: "htAVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseBibMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseBibMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVLBees(on root: SCNNode) {
        if root.childNode(withName: "htAVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseBibMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVLDew(on root: SCNNode) {
        if root.childNode(withName: "htAVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseBibMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseBibMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseBibMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVLStone(on root: SCNNode) {
        if root.childNode(withName: "htAVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseBibMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoseBibMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoseBibMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVLBase(on root: SCNNode) {
        if root.childNode(withName: "htAVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoseBibMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoseBibMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseBibMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
