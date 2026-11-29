import SceneKit
import UIKit

/// Soft HT SoftStrapWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOABlooms(on: root)
        addKOAStems(on: root)
        addKOALeaves(on: root)
        addKOABees(on: root)
        addKOADew(on: root)
        addKOAGrass(on: root)
        addKOAButterfly(on: root)
        addKOAStone(on: root)
        addKOASoil(on: root)
        addKOACloth(on: root)
        addKOABase(on: root)
        addKOAShadow(on: root)
        polishSoftStrapWashBarnMossCrestMaterials(on: root)
    }

    private static func addKOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOAStems(on root: SCNNode) {
        if root.childNode(withName: "htKOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOABees(on root: SCNNode) {
        if root.childNode(withName: "htKOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOADew(on root: SCNNode) {
        if root.childNode(withName: "htKOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOAStone(on root: SCNNode) {
        if root.childNode(withName: "htKOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOASoil(on root: SCNNode) {
        if root.childNode(withName: "htKOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOACloth(on root: SCNNode) {
        if root.childNode(withName: "htKOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOABase(on root: SCNNode) {
        if root.childNode(withName: "htKOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
