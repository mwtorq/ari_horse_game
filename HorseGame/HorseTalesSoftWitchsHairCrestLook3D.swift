import SceneKit
import UIKit

/// Soft HT SoftWitchsHairCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWitchsHairCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTsiBlooms(on: root)
        addTsiStems(on: root)
        addTsiLeaves(on: root)
        addTsiBees(on: root)
        addTsiDew(on: root)
        addTsiGrass(on: root)
        addTsiButterfly(on: root)
        addTsiStone(on: root)
        addTsiSoil(on: root)
        addTsiCloth(on: root)
        addTsiBase(on: root)
        addTsiShadow(on: root)
        polishSoftWitchsHairCrestMaterials(on: root)
    }

    private static func addTsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWitchsHairCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsiStems(on root: SCNNode) {
        if root.childNode(withName: "htTsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWitchsHairCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWitchsHairCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTsiBees(on root: SCNNode) {
        if root.childNode(withName: "htTsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWitchsHairCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsiDew(on root: SCNNode) {
        if root.childNode(withName: "htTsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWitchsHairCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWitchsHairCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWitchsHairCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsiStone(on root: SCNNode) {
        if root.childNode(withName: "htTsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWitchsHairCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWitchsHairCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWitchsHairCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsiBase(on root: SCNNode) {
        if root.childNode(withName: "htTsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWitchsHairCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWitchsHairCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWitchsHairCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
