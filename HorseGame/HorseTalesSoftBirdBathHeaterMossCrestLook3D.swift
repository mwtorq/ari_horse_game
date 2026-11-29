import SceneKit
import UIKit

/// Soft HT SoftBirdBathHeaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirdBathHeaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSQBlooms(on: root)
        addDSQStems(on: root)
        addDSQLeaves(on: root)
        addDSQBees(on: root)
        addDSQDew(on: root)
        addDSQGrass(on: root)
        addDSQButterfly(on: root)
        addDSQStone(on: root)
        addDSQSoil(on: root)
        addDSQCloth(on: root)
        addDSQBase(on: root)
        addDSQShadow(on: root)
        polishSoftBirdBathHeaterMossCrestMaterials(on: root)
    }

    private static func addDSQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirdBathHeaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSQStems(on root: SCNNode) {
        if root.childNode(withName: "htDSQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirdBathHeaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirdBathHeaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSQBees(on root: SCNNode) {
        if root.childNode(withName: "htDSQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirdBathHeaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSQDew(on root: SCNNode) {
        if root.childNode(withName: "htDSQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirdBathHeaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirdBathHeaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirdBathHeaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSQStone(on root: SCNNode) {
        if root.childNode(withName: "htDSQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirdBathHeaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBirdBathHeaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBirdBathHeaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSQBase(on root: SCNNode) {
        if root.childNode(withName: "htDSQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBirdBathHeaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBirdBathHeaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirdBathHeaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
