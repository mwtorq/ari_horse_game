import SceneKit
import UIKit

/// Soft HT SoftStrapPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNWBlooms(on: root)
        addKNWStems(on: root)
        addKNWLeaves(on: root)
        addKNWBees(on: root)
        addKNWDew(on: root)
        addKNWGrass(on: root)
        addKNWButterfly(on: root)
        addKNWStone(on: root)
        addKNWSoil(on: root)
        addKNWCloth(on: root)
        addKNWBase(on: root)
        addKNWShadow(on: root)
        polishSoftStrapPegBarnMossCrestMaterials(on: root)
    }

    private static func addKNWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNWStems(on root: SCNNode) {
        if root.childNode(withName: "htKNWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNWBees(on root: SCNNode) {
        if root.childNode(withName: "htKNWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNWDew(on root: SCNNode) {
        if root.childNode(withName: "htKNWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNWStone(on root: SCNNode) {
        if root.childNode(withName: "htKNWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNWBase(on root: SCNNode) {
        if root.childNode(withName: "htKNWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
