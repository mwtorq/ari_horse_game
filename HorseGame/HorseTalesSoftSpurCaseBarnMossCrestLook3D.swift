import SceneKit
import UIKit

/// Soft HT SoftSpurCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICIBlooms(on: root)
        addICIStems(on: root)
        addICILeaves(on: root)
        addICIBees(on: root)
        addICIDew(on: root)
        addICIGrass(on: root)
        addICIButterfly(on: root)
        addICIStone(on: root)
        addICISoil(on: root)
        addICICloth(on: root)
        addICIBase(on: root)
        addICIShadow(on: root)
        polishSoftSpurCaseBarnMossCrestMaterials(on: root)
    }

    private static func addICIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICIStems(on root: SCNNode) {
        if root.childNode(withName: "htICIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICILeaves(on root: SCNNode) {
        if root.childNode(withName: "htICILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICIBees(on root: SCNNode) {
        if root.childNode(withName: "htICIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICIDew(on root: SCNNode) {
        if root.childNode(withName: "htICIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICIGrass(on root: SCNNode) {
        if root.childNode(withName: "htICIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICIStone(on root: SCNNode) {
        if root.childNode(withName: "htICIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICISoil(on root: SCNNode) {
        if root.childNode(withName: "htICISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICICloth(on root: SCNNode) {
        if root.childNode(withName: "htICICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICIBase(on root: SCNNode) {
        if root.childNode(withName: "htICIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICIShadow(on root: SCNNode) {
        if root.childNode(withName: "htICIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
