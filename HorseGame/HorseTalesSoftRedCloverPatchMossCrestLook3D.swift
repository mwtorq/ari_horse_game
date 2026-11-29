import SceneKit
import UIKit

/// Soft HT SoftRedCloverPatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedCloverPatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAALBlooms(on: root)
        addAALStems(on: root)
        addAALLeaves(on: root)
        addAALBees(on: root)
        addAALDew(on: root)
        addAALGrass(on: root)
        addAALButterfly(on: root)
        addAALStone(on: root)
        addAALSoil(on: root)
        addAALCloth(on: root)
        addAALBase(on: root)
        addAALShadow(on: root)
        polishSoftRedCloverPatchMossCrestMaterials(on: root)
    }

    private static func addAALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedCloverPatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAALStems(on root: SCNNode) {
        if root.childNode(withName: "htAALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedCloverPatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedCloverPatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAALBees(on root: SCNNode) {
        if root.childNode(withName: "htAALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedCloverPatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAALDew(on root: SCNNode) {
        if root.childNode(withName: "htAALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedCloverPatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAALGrass(on root: SCNNode) {
        if root.childNode(withName: "htAALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedCloverPatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedCloverPatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAALStone(on root: SCNNode) {
        if root.childNode(withName: "htAALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedCloverPatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAALSoil(on root: SCNNode) {
        if root.childNode(withName: "htAALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedCloverPatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAALCloth(on root: SCNNode) {
        if root.childNode(withName: "htAALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedCloverPatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAALBase(on root: SCNNode) {
        if root.childNode(withName: "htAALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedCloverPatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAALShadow(on root: SCNNode) {
        if root.childNode(withName: "htAALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAALShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedCloverPatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedCloverPatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
