import SceneKit
import UIKit

/// Soft HT SoftLambsquarters accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLambsquartersLook3D {

    static func applyAll(on root: SCNNode) {
        addLmqBlooms(on: root)
        addLmqStems(on: root)
        addLmqLeaves(on: root)
        addLmqBees(on: root)
        addLmqDew(on: root)
        addLmqGrass(on: root)
        addLmqButterfly(on: root)
        addLmqStone(on: root)
        addLmqSoil(on: root)
        addLmqCloth(on: root)
        addLmqBase(on: root)
        addLmqShadow(on: root)
        polishSoftLambsquartersMaterials(on: root)
    }

    private static func addLmqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLambsquartersBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmqStems(on root: SCNNode) {
        if root.childNode(withName: "htLmqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLambsquartersStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLambsquartersLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmqBees(on root: SCNNode) {
        if root.childNode(withName: "htLmqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLambsquartersBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmqDew(on root: SCNNode) {
        if root.childNode(withName: "htLmqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLambsquartersDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmqGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLambsquartersGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLambsquartersButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmqStone(on root: SCNNode) {
        if root.childNode(withName: "htLmqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLambsquartersStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmqSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLambsquartersSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmqCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLambsquartersCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmqBase(on root: SCNNode) {
        if root.childNode(withName: "htLmqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLambsquartersBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmqShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLambsquartersShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLambsquartersMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
