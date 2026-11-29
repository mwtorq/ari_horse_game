import SceneKit
import UIKit

/// Soft HT SoftFlapDiscWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlapDiscWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKLBlooms(on: root)
        addEKLStems(on: root)
        addEKLLeaves(on: root)
        addEKLBees(on: root)
        addEKLDew(on: root)
        addEKLGrass(on: root)
        addEKLButterfly(on: root)
        addEKLStone(on: root)
        addEKLSoil(on: root)
        addEKLCloth(on: root)
        addEKLBase(on: root)
        addEKLShadow(on: root)
        polishSoftFlapDiscWeldMossCrestMaterials(on: root)
    }

    private static func addEKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlapDiscWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKLStems(on root: SCNNode) {
        if root.childNode(withName: "htEKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlapDiscWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlapDiscWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKLBees(on root: SCNNode) {
        if root.childNode(withName: "htEKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlapDiscWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKLDew(on root: SCNNode) {
        if root.childNode(withName: "htEKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlapDiscWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlapDiscWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlapDiscWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKLStone(on root: SCNNode) {
        if root.childNode(withName: "htEKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlapDiscWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlapDiscWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlapDiscWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKLBase(on root: SCNNode) {
        if root.childNode(withName: "htEKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlapDiscWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlapDiscWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlapDiscWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
