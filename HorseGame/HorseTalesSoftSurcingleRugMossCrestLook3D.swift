import SceneKit
import UIKit

/// Soft HT SoftSurcingleRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurcingleRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHGBlooms(on: root)
        addFHGStems(on: root)
        addFHGLeaves(on: root)
        addFHGBees(on: root)
        addFHGDew(on: root)
        addFHGGrass(on: root)
        addFHGButterfly(on: root)
        addFHGStone(on: root)
        addFHGSoil(on: root)
        addFHGCloth(on: root)
        addFHGBase(on: root)
        addFHGShadow(on: root)
        polishSoftSurcingleRugMossCrestMaterials(on: root)
    }

    private static func addFHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurcingleRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHGStems(on root: SCNNode) {
        if root.childNode(withName: "htFHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurcingleRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurcingleRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHGBees(on root: SCNNode) {
        if root.childNode(withName: "htFHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurcingleRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHGDew(on root: SCNNode) {
        if root.childNode(withName: "htFHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurcingleRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurcingleRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurcingleRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHGStone(on root: SCNNode) {
        if root.childNode(withName: "htFHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurcingleRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSurcingleRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSurcingleRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHGBase(on root: SCNNode) {
        if root.childNode(withName: "htFHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSurcingleRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSurcingleRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurcingleRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
