import SceneKit
import UIKit

/// Soft HT SoftStableBlanketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableBlanketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUABlooms(on: root)
        addAUAStems(on: root)
        addAUALeaves(on: root)
        addAUABees(on: root)
        addAUADew(on: root)
        addAUAGrass(on: root)
        addAUAButterfly(on: root)
        addAUAStone(on: root)
        addAUASoil(on: root)
        addAUACloth(on: root)
        addAUABase(on: root)
        addAUAShadow(on: root)
        polishSoftStableBlanketMossCrestMaterials(on: root)
    }

    private static func addAUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableBlanketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUAStems(on root: SCNNode) {
        if root.childNode(withName: "htAUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableBlanketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableBlanketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUABees(on root: SCNNode) {
        if root.childNode(withName: "htAUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableBlanketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUADew(on root: SCNNode) {
        if root.childNode(withName: "htAUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableBlanketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableBlanketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableBlanketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUAStone(on root: SCNNode) {
        if root.childNode(withName: "htAUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableBlanketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUASoil(on root: SCNNode) {
        if root.childNode(withName: "htAUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableBlanketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUACloth(on root: SCNNode) {
        if root.childNode(withName: "htAUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableBlanketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUABase(on root: SCNNode) {
        if root.childNode(withName: "htAUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableBlanketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableBlanketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableBlanketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
