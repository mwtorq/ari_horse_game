import SceneKit
import UIKit

/// Soft HT SoftStrapClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUWBlooms(on: root)
        addCUWStems(on: root)
        addCUWLeaves(on: root)
        addCUWBees(on: root)
        addCUWDew(on: root)
        addCUWGrass(on: root)
        addCUWButterfly(on: root)
        addCUWStone(on: root)
        addCUWSoil(on: root)
        addCUWCloth(on: root)
        addCUWBase(on: root)
        addCUWShadow(on: root)
        polishSoftStrapClampMossCrestMaterials(on: root)
    }

    private static func addCUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUWStems(on root: SCNNode) {
        if root.childNode(withName: "htCUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUWBees(on root: SCNNode) {
        if root.childNode(withName: "htCUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUWDew(on root: SCNNode) {
        if root.childNode(withName: "htCUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUWStone(on root: SCNNode) {
        if root.childNode(withName: "htCUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUWBase(on root: SCNNode) {
        if root.childNode(withName: "htCUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
