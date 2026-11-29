import SceneKit
import UIKit

/// Soft HT SoftStrapMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOGBlooms(on: root)
        addKOGStems(on: root)
        addKOGLeaves(on: root)
        addKOGBees(on: root)
        addKOGDew(on: root)
        addKOGGrass(on: root)
        addKOGButterfly(on: root)
        addKOGStone(on: root)
        addKOGSoil(on: root)
        addKOGCloth(on: root)
        addKOGBase(on: root)
        addKOGShadow(on: root)
        polishSoftStrapMountBarnMossCrestMaterials(on: root)
    }

    private static func addKOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOGStems(on root: SCNNode) {
        if root.childNode(withName: "htKOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOGBees(on root: SCNNode) {
        if root.childNode(withName: "htKOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOGDew(on root: SCNNode) {
        if root.childNode(withName: "htKOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOGStone(on root: SCNNode) {
        if root.childNode(withName: "htKOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOGBase(on root: SCNNode) {
        if root.childNode(withName: "htKOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
