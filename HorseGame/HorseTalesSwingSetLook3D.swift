import SceneKit
import UIKit

/// Soft HT swing set accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSwingSetLook3D {

    static func applyAll(on root: SCNNode) {
        addFrame(on: root)
        addSeats(on: root)
        addChains(on: root)
        addBeam(on: root)
        addSlide(on: root)
        addLadder(on: root)
        addSand(on: root)
        addToy(on: root)
        addFence(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishSwingSetMaterials(on: root)
    }

    private static func addFrame(on root: SCNNode) {
        if root.childNode(withName: "htSwingFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingFrame"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let f = GeometryKit3D.swingSetFrame(index: i)
            f.position = SCNVector3(p.x + 2.0 + Float(i) * 2.0, 0, p.z + 0.5)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addSeats(on root: SCNNode) {
        if root.childNode(withName: "htSwingSeats", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingSeats"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let s = GeometryKit3D.swingSetSeat(index: i)
            s.position = SCNVector3(p.x + 2.5 + Float(i) * 0.8, 0.5, p.z + 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addChains(on root: SCNNode) {
        if root.childNode(withName: "htSwingChains", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingChains"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let c = GeometryKit3D.swingSetChain(index: i)
            let seat = i / 2
            let side = i % 2
            c.position = SCNVector3(p.x + 2.4 + Float(seat) * 0.8 + Float(side) * 0.2, 1.2, p.z + 0.5)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addBeam(on root: SCNNode) {
        if root.childNode(withName: "htSwingBeam", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingBeam"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.swingSetBeam()
        b.position = SCNVector3(p.x + 3.0, 2.0, p.z + 0.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addSlide(on root: SCNNode) {
        if root.childNode(withName: "htSwingSlide", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingSlide"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.swingSetSlide()
        s.position = SCNVector3(p.x + 4.2, 0.5, p.z + 0.5)
        s.eulerAngles.z = -0.5
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addLadder(on root: SCNNode) {
        if root.childNode(withName: "htSwingLadder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingLadder"
        let p = WorldCoords3D.place(.lawn)
        let l = GeometryKit3D.swingSetLadder()
        l.position = SCNVector3(p.x + 4.0, 0, p.z + 0.8)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addSand(on root: SCNNode) {
        if root.childNode(withName: "htSwingSand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingSand"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.swingSetSand()
        s.position = SCNVector3(p.x + 3.0, 0.02, p.z + 0.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addToy(on root: SCNNode) {
        if root.childNode(withName: "htSwingToy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingToy"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.swingSetToy()
        t.position = SCNVector3(p.x + 2.3, 0.05, p.z + 0.8)
        group.addChildNode(t); root.addChildNode(group)
    }

    private static func addFence(on root: SCNNode) {
        if root.childNode(withName: "htSwingFence", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingFence"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let f = GeometryKit3D.swingSetFence(index: i)
            f.position = SCNVector3(p.x + 2.0 + Float(i) * 0.8, 0, p.z + 1.2)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htSwingPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingPath"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.swingSetPath(index: i)
            s.position = SCNVector3(p.x + 2.5 + Float(i) * 0.4, 0, p.z + 0.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htSwingBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.swingSetBase()
        b.position = SCNVector3(p.x + 3.0, 0, p.z + 0.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwingShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwingShadow"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.swingSetShadow()
        s.position = SCNVector3(p.x + 3.0, 0.01, p.z + 0.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishSwingSetMaterials(on root: SCNNode) {
        let prefixes = ["htSwing"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.85 }
                mat.metalness.contents = 0.08
            }
        }
    }
}
