import SceneKit
import UIKit

/// Soft HT SoftSpoolMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBXBlooms(on: root)
        addKBXStems(on: root)
        addKBXLeaves(on: root)
        addKBXBees(on: root)
        addKBXDew(on: root)
        addKBXGrass(on: root)
        addKBXButterfly(on: root)
        addKBXStone(on: root)
        addKBXSoil(on: root)
        addKBXCloth(on: root)
        addKBXBase(on: root)
        addKBXShadow(on: root)
        polishSoftSpoolMountBarnMossCrestMaterials(on: root)
    }

    private static func addKBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBXStems(on root: SCNNode) {
        if root.childNode(withName: "htKBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBXBees(on root: SCNNode) {
        if root.childNode(withName: "htKBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBXDew(on root: SCNNode) {
        if root.childNode(withName: "htKBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBXStone(on root: SCNNode) {
        if root.childNode(withName: "htKBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBXBase(on root: SCNNode) {
        if root.childNode(withName: "htKBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
